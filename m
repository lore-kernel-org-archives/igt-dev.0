Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8DE606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C0aOZUoE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E866F10E66B;
	Wed,  9 Dec 2026 10:25:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0D8310E611
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 10:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796811889; x=1828347889;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=90XVEHYLQX0yU80QzoH01iRVcXUohFDwzk5Bh5yDEAM=;
 b=C0aOZUoE/+JRu9rcYJbgWIIXfubd7NXhAoNLzucRrwqU2tj+1kuuVFCh
 YbXWH1Mj+cM/p6onuRW+ebcr5ggsA7ntljRkSV/bWUJQhCFrNIZyeTRSz
 HLytEYf0iIVrsv6jqy28Xy1tRJSWGahkUZCENd9kC0KCA95LlE59cMF0N
 DzvR/oH6ETcg+BJSR1oE4FF5HQ7Af9ENHM3TEn0pgzxZiaMXgRodA/hWb
 BRxXzxVUpDz65wQDxvopVXLTC5QqN+TDmIFVaW96mZfiSUEa6fFGTnBCC
 t5Q4RsZon3jV6/j2NYGJA/xsiTZInzPp9xANMa2W4ZW3+rBTGS/jGPbyW g==;
X-CSE-ConnectionGUID: CjzPnLV5RmSKRAV+1kV5bw==
X-CSE-MsgGUID: KgrN2yYER1q0E8H71Gj8Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5795908"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795908"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:24:49 -0800
X-CSE-ConnectionGUID: s/JzzbIFSjGh9SL4BpQxqA==
X-CSE-MsgGUID: GYLWZPAeQVig/cb6IiW3tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15449798"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:24:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:24:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:24:48 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:24:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NYys7R7lKgn51urcuOyVMJah0wWIelzmYb+Td8Fpvn5LKqq5c1DJut+8Pmk1XvmVWbrIkd1hBWUdWSNkFG3OvJ0p9FG+M0jJZN3DZF+wKqcitlEll0TrOTP0my+dEYmMBEq+4bot4ok5eOs2Jgzhue2vADsOpM9MyWMVxqJDAy9Y7rJbDcteaoQBVQteyHIwlYxfk57ROQ1Y4GV7GSiTWL2w3KlFK7coBbiAclaHTrfEeDg3peOHu+7h1W4+LT2gHw+tGibPTvAcddBJ2IER6GEaSNUt1FjccaZ707/N9PDVbA4Bh5NO16H6ywnGmrpwAq2+WFlreudpEAJ3xumMgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=90XVEHYLQX0yU80QzoH01iRVcXUohFDwzk5Bh5yDEAM=;
 b=Zp7WS8mssIxS0DSiDvmOrmCs1f8a74YDoFU6hghOBg3gQFqjBZm2aQdOI6FZJX8ftnKGuDX8nBV/YnOzBfqhrs0mWdawypjnxVCBFBxH88M4hxngDIy62iqMdqz75tnv0ng/MJp1J1/g7RjZNMo3cwsn5zo6uGMyACyZa9eWD6DShrlh7pE1S7qkNhz5eW8y4hU4IJbJFv8DPY7gzE1P911nVQz9uWaXBP52vCauy6QsfS7sJ+WS+SsPqa7PxoaaTeyGxX0hEfMsf3pAj0C4YIkwgxJefWm+Q5UvX6ZocUjifmJog8RiqdngdF94OWL0RnbuaZasT9z7wQYVby3LWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by IA1PR11MB7270.namprd11.prod.outlook.com
 (2603:10b6:208:42a::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:24:41 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:24:40 +0000
Date: Wed, 9 Dec 2026 10:24:30 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 03/12] tools/gputop/xe_gputop: count counters
 per engine
Message-ID: <nhvipgl756xut5m736uxoemj5t6ia3laj3slnlah3dvi2a4ovl@hj57idphfadi>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <e6cb4567f8dabea22d9b1b33a4e08d63d0f18a6b.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <e6cb4567f8dabea22d9b1b33a4e08d63d0f18a6b.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DB9PR06CA0006.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::11) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|IA1PR11MB7270:EE_
X-MS-Office365-Filtering-Correlation-Id: a3c419b6-149b-42a1-d6e1-08df55dea253
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 5tTf3fKTU9msFM7AsJucO1CsX17yRqgS11ZPXEbd6YqsZl2npfPzdp1lyllaP2VX2Ah6mXmbLtBf2O9KnuQw19gQtcRki5WXeLTQle5VgJ+pEDnzyz2sPjPX89CquhGY9QdHzPX31J/iXAmWesJpU62OkF6CWcg4tKvF2c7kw15OulqLtExjd9njvPlOh/xN6U3ickkLbemB+WnJBNhXMusla9O4vqCe8+dKmm/ZYg5YnR3K8uvEbQcWNg5030OD5gLh+7eJCnl4azmW7ncq8ayp7rVRJQqyVIz45ef5qW3aNbWy9zJ+LhgVB5wTIMm2gJKQN7QKhzeVZR+Xqe5AhduFfIY3XpoTJvy1Upbwv/iGhZHHXinnpBsQHyYlBFVh3kOBmx2VWIGULBFQG0MOewrxzEOWFxmhQFi9jPXiHvRoB3xkd43xGnmg/+mE5+MZ1AjzlHOPBkiQsAeWHOTmPNWu5ec0JDSaB3SyRvBDgWtmJy7/w21jjWSFSqXUgRhRYC5CfQeMKtdSfN/Gvz9tmJr8UiErpRCbGHIRSDdrSY7uRqKw5QQVpnQd/StA22UvV3IUEFANTO/k/xWqbtOn1eeXOTr2VhU1blUgjKGTH2qF9c9G5TFF9CfP/OYpS7GCy3ffmhL4H4gU5vX9aNeiV9CskejdDnCJik5zMHo4aaI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnpMOGVLVlR4SHBGU3F1MVVUaHR6UVVDdzAzUWd0VUprSDBaYUU2YUUvekRW?=
 =?utf-8?B?WjJ5Z3BxdXBXaFVUSHFkaUFBdzdnZlZ0cWVlemlha3c3cnFQbWo0aCtRcnJ3?=
 =?utf-8?B?T1orQmJBSzEvWkJtNDUvdW85MlN5L045K3BCanR4dVZIb09IWU5hUDRJT1Vm?=
 =?utf-8?B?YUF3aFlTcnB4aURRVi9FVTNYNTg4QVUxSTVzZVJjMkRBT2JaaG1WK0VNL1Nn?=
 =?utf-8?B?TEJkY05hbmF4UDJhTHZSS1hzaVV3aGQrbWZ5V0dnOUIvWGhKY0ZsdjhWbmJR?=
 =?utf-8?B?ZnhCTERZWjNWS1h0ZjMyQmk1aGtJM3BJYjl3cjhCYklNM0RtMFozcm90M3o4?=
 =?utf-8?B?THMvbDNrTFNlNW1zN1h5dlJPUUVhQlFYRVJQS1h1Qmkwamd2WmVDZktiMSsx?=
 =?utf-8?B?NHEyZjI0dnBvdEpvMkl5ZGpwQVlweGpuUDRhdVowN1FMeTZFejdReXpjdDF2?=
 =?utf-8?B?eUtUUHVTWU5EZlM3TXJtQitaZW5HNXQ4NUVRVlpERitkV2hSUDFVWDdPU0gx?=
 =?utf-8?B?WnZKWFpBeVozSC94Um1CNHlyUERkNDBGL05OMlFzU0NrUURnQTRBdEYvOEVM?=
 =?utf-8?B?NmRnR043YmZtRkYwdUdSZ0ZJQlpTdmUycEJDUXFFZms5em41UVNsTXdXUWY0?=
 =?utf-8?B?ckFxbHhOd0Q5QStsVDRJaXJWUVlkV29ZYnZMWm9YK2p6bXkvQzFFQTR6bWhO?=
 =?utf-8?B?cFdDbC9UaWhFb1ZwbE51M2NBWlYrTWp2ZWxWb1ZSb1MxZ0xxOHlVVVZzREpF?=
 =?utf-8?B?Y0FTNWcvMmVNb0ZOaVE0T1F1S2VZU3VScWd6cERzYU5WcDNRT1RWU3kzTzlW?=
 =?utf-8?B?azljbFh0YUZJOVlZSU5WNS9BTmQwYjZLbkJMQzQ2anQxbU9LbURtV3ltK01r?=
 =?utf-8?B?SVNmZnMrOUIxd2s2eDVKVEc3ei9leVhzOGtBNEFXU0RIUDkwWFp0WW9PdWJC?=
 =?utf-8?B?anZnUFluclE1Ujl1UnA4Z1dQUkRsaDhxVHVTV1FZSlMrVEdUenNyNWprS1Y3?=
 =?utf-8?B?ZDIxK0RkNEZmc1ZwcnJDMkd5M0poMzlyRmlFbnVYVWNPa1E5Mys0NWN4MTUv?=
 =?utf-8?B?UG4rU2N6dTdrdjhGTjE5MFJSOWZxbEFKU1pIVnIwb1gvUlBsL1gwMDVveWN3?=
 =?utf-8?B?Z1hPcVlqWWpFMWMvUk9lM1l0TStDekFncnBGc01LOG5Fc3IzTktBSXdDRWJJ?=
 =?utf-8?B?TENLOHlDTUhCakk2dUtjZ0FxaEV3K1NtS2hKOHBTeXZHU2RhY3Bmb21OVFZ4?=
 =?utf-8?B?UmMwSlUvb0F2VUpaMHZ1d3Vsczh5b3hDUGhlQjlkdmFKU2JnTldORU5BQkRN?=
 =?utf-8?B?Sm9oSnkwcUhObzJrbDRpMEVhNmVVOERrejEveHFLMk4wL1A0d2ZCZTFyL0Fx?=
 =?utf-8?B?d0NCS3RrTXI1YVBvWGdWV294ZGhzaGkyOFJ2Y0ZQdlk4UlV5R0xmS01XT3l0?=
 =?utf-8?B?dDB4NTRsTU5uUTNkMmNLL2FmdGU3RTMyckRaODdGajg0Z28wRzlDTFFTMU9m?=
 =?utf-8?B?ZGNsTWFKVWdEQ1BIdHJUdzNyekptUkFRb28xbXQ5VmJzVHViWWkxYjJmeEUr?=
 =?utf-8?B?OU5TUTBucWRKYzdsbmRUODFWMjZOQzFKTjlDYVpsb0x3VUpNQnVScFIrZDA2?=
 =?utf-8?B?R0twazF6Y3NDNG9aTUp0b0hzL09pM0gwTk1Ia3hFUDZETGpJc2NIbDIwSmJm?=
 =?utf-8?B?ZXVsUEsxMENQc3F1UXdQN0FWUzlzY0RlL3pjc2VXMnhSM0ZodTEzMTNHVGV5?=
 =?utf-8?B?dGlrUVhLTlBYd1N1aFpYcFB4NlByY0RpYTc5R0RubGg2aXBUK1VBaFRqU1V2?=
 =?utf-8?B?TGFVYUZhRUhvc1V1Q2c1RFBnWFFyYWdlaUwwNTlPc2JOa0NORDh6V3RuZUtP?=
 =?utf-8?B?NkJrQ1R6TXQwNE1TemxiK1p1WXFlUjlSbnJTWkZ4dzVvNm91YWYyclkwZFhD?=
 =?utf-8?B?N2xOdXIvcG5Jb2k1OFAvNEM1QXpoUlhJakdTL09IclJTOFladVA3MmxIQnFW?=
 =?utf-8?B?MVorazhkQzh0K29MMkgwRjJWRHg5ZnRoSktHZFBDL1ZWdE1hcUJZd2t3NXU1?=
 =?utf-8?B?RU1JVWdHNlE0SFlHVVZrckhVU3FDZkt6akdyRG82NXBreFhDSlp4K01icVpt?=
 =?utf-8?B?SUlPWGJ3UnllTXBUMmhtejMwUDc1WWRBTmFRbGNHZFd6QVpWWXBnT3MwbnRn?=
 =?utf-8?B?Ry8zTmVTb1VvWEtkbHIzTmdoRGNYcWpGVVZUQ08zZExySWxQdjdsU3gvVE8v?=
 =?utf-8?B?cVhZMVVRaUYxVnBBNzRyY1VmYmVob1I4a2M0MWV3TnFzWG95cGVwZmY0bFh0?=
 =?utf-8?B?TVJGSnZ6cEhhWFhYckZJZHJNTlpoMmdjekRIcEYzVUtBY0o0WWNsejAzakpZ?=
 =?utf-8?Q?7u/w58Esme/yvxFU=3D?=
X-Exchange-RoutingPolicyChecked: n+Ons9Oxty1iNoXXLvLIj/Si5WWpHrC+t5dJ937ELfM06UE67A2q5s5g8vVmUe+nrHuhemFIlBb1q242P07P0X3gZtnLKQOwE5SQ+iYKtFJFdQvQvMP3DbbGuTtVP9U2ChDvGOh5wNs40ukVrpwZ0SZFARNQGOOskZ3lOkP21z1WaGE5oMFFUvTnwhqRV7AQ2dz0NbaKbAaf2bksfNCYe+ZMrlnOvToYp2Dg+JwIMYMa7iNWImllXVF92IgB7sYimNEv4Okor3/JlQQKJO6RSB/Y4uDU9RArBLWzElPZKZ4UPsxK2uH1Dsec+yU2is/c84Vp+cIIB+UU4zCxAi+UEQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a3c419b6-149b-42a1-d6e1-08df55dea253
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:24:40.5117 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eiwUb6QLzoBJVSSe/5oFtPc3mN36QlcbetsE8d4y73BAPapf93iflZ+g4X0QzpLeaQL7+y51R7D+LUxoyQt/QxzcIE+C4idVCBUB3yIvPPs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7270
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:27 +0100, Sebastian Brzezinka wrote:
> print_engines_header() only prints the "ENGINES ACTIVITY" header when an
> engine has a non-zero num_counters, but xe_pmu_init() never set it, so
> the header was never shown for xe devices. Count the two counters opened
> for each engine, as the i915 backend does.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop/xe_gputop.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
> index 543e7b9f0..20d1a5a8f 100644
> --- a/tools/gputop/xe_gputop.c
> +++ b/tools/gputop/xe_gputop.c
> @@ -304,6 +304,8 @@ int xe_pmu_init(const void *obj, int index)
>  			       &engines->fd);
>  		if (fd < 0)
>  			return -1;
> +
> +		engine->num_counters += 2;
>  	}
>  	return 0;
>  }
> -- 
> 2.56.1
> 

Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
