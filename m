Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A4A606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a2c8BSKu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9A8E10E260;
	Tue, 15 Dec 2026 09:01:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F14610FC9D
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 09:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797325220; x=1828861220;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=DyWjVk4l2t/Fq9pcNFv8Ozvf4dqPRjOo2sFeuMLcdqU=;
 b=a2c8BSKur8upRqfKLh4OT0DpPWepuf8QjmC5uVed+A70drZXvV6qgbRS
 WgP4zfT/CIU4LvVJoKjsdd7h1YZHyyrz+JHQEOciupyYlEjdjXJFNzxRO
 +hBOfNcj7sOylyX7sdE33aTXjN4n9cFCYOAtW7fCi9QgqEeJY3dp45KAZ
 0EFY66dCecylOTpQ/09jk9TouidC0WycluprWFUeUluMWNE8Sv93ncwzL
 rC45F4ATv4qyohb18cw28h2myE34j5sXIW9NSWTILQSIF6vJ5TQS+oYZ6
 KGGkPKBU7hKDqz7Nw3ykHxIMzMizXL5cmKOWRR2mz461qlJMPsucHF7Xz Q==;
X-CSE-ConnectionGUID: 9MhDCz05RqKHGqlhyTdaGg==
X-CSE-MsgGUID: xvVEARXtTRWENAYR8xxmOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6339310"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6339310"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:00:20 -0800
X-CSE-ConnectionGUID: 6dVdhAfYSIClJLKS++GQRA==
X-CSE-MsgGUID: gHPhp5IYRG6In744/BAF7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17121672"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:00:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:00:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 01:00:17 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:00:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i0UbzIXLc7a9iWQhykS+3tH0p/cgYtL5SZijLs/3Fko4+Ceeww4kV1R85TxlWFYM63N5vah9ZBwFc02OjmyU+UafqgN2YHX/MOhkQKa1ipeyjserorbXfhBU6iUuDddVo3AXm12ryU0BOvkcx36dNJNur9s/R6RWUHTeo4d0whBn3Zkp3+9QLnsg/XjCvrEM2L7qISKOD+KSlfGQoVad83ZyNmth2No4OX2nzGEYGKDJSoYUpgg0fzxW7B7QMEMCrKP0KKo7w3fd/j6uE+LXBUcbTKqxcNGVv4gnBDUJBSiydjcLog91Sw2wVqUSaU1r8iYUQl53jDAK9DjSyZYk2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DyWjVk4l2t/Fq9pcNFv8Ozvf4dqPRjOo2sFeuMLcdqU=;
 b=ywvAfa3BNM6+r+p6zFboC/xkgJYDnBmr/H80f82CRE0FPvQGNrOJZGRxiPvOL+bQS6AeNnnoEWq4ZiT94UWfQGOxl1jQlzxinMPyDWU3qNHQsUdgKpuf03OLBO7kO96YYBfhdXIdKNrmq3kmomRX4pTYxcWbyBz0T5QEnHRsmUdyJNSEzXkGFj6xT4g+78qfdrO6LBu81XyUe0jGecvqBS5EcrPUmk7tro0/f5qsQKn45mWLF3xSHfh773Ihh5R9u5ZPFRNAbUnoD8RHYInplH4NvU/lw5MPIuQ2lb0lkXpNt1l2jIz1bhmSsSGuFV4tYDdcxvFD2jc+/rifzTgbzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by CY8PR11MB7394.namprd11.prod.outlook.com
 (2603:10b6:930:85::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 09:00:15 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 09:00:15 +0000
Date: Tue, 15 Dec 2026 09:00:05 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 09/12] tools/meson: build gputop PMU backends as
 part of gputop
Message-ID: <abqa75hw6sckmdq5fwetwt46bz5m4ya32fyimaor7ewt55puqp@ea6ga3w4duaw>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <253bef7c35b2e475ada2a7ff19e02c44e8d9b09f.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <253bef7c35b2e475ada2a7ff19e02c44e8d9b09f.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DB8P191CA0029.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::39) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|CY8PR11MB7394:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c4bf1ab-1e6b-4156-5f07-08df5a89d5b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: OXW/REpKfhiqAYkE7YvipSoEXzw8dy7lg1wRMfUqGUDimb7daev1NoZP3TgBjWWB70pWv48BOiotKFGsJ1CcdVqsGMBR0XVo2gBldwjnlM3buLlulzSzrbY7baYHTBq569A1SxTyApQdI73Acn3okYZwyx/lI8upB5awE6HM0644E2H3EA2FPhNEEnAlm5hgCWLj+GMjmNqiykYZFWaaG6G+xFPirAKp8KHPQxMnroDiJ+Y7MZHIjobraoBVSt13FRZq78SCzFKQOvl7apE2WPl4yYNbuCp7j+bPKBWr/csKNyXfBmOWwjUXNekePVyQWkxrko9Rg3pfxAro+AhGnLvUJwmVCT3VlMwCugZPajgm5yJCA7YNjOYZr1HS4fZXoQ++xe3aMUFbheQBp1KNADGiMmE4fwMXnrBdwyytBAt9yM64Z51uauGiFG6AnDxLnSMnHiXjKvssYGiZFi4HHYaruMtWpMK1YdO7u5+IEeBuCfyIFFAZbdgl6rVafyZPUBDma7RyLMRVBftQauwxY95TVHsfoCREGXPcJnUjkqbCwREQ8fYu9Qg3ee4yRKizTHIW5no7vZuj+3e3rzCEb8rnOxuLhFwBCcmjsaSeUPNv4ITRtYtwXAseRSVyuxTqIWlAG5zDT1f9HaeXwnI+UXVQNKU/IxiljqA+LglV2Dc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ykd4T05lN0QrbE04dXc4bi9qNDRhYlU5QzlXYjZFMHNaZ1pualdvby9pci8r?=
 =?utf-8?B?QWZnWHpkaTFtRTVDMnJLa01seDZPU1pBK0JFUnFiRGFXdlI3RkRNOXFLb0lO?=
 =?utf-8?B?ank3VEhNczlWZGRUWUIrU3pLTDZ6SE1FcFdjZE84RjZ2OEhicnJWUW1lNlBZ?=
 =?utf-8?B?ZzB2czIvZHJxRm1PcE1TcjVMMXY4b3ZwUmdEQjNCd0Y1OXVjVW5lUUhSUjNy?=
 =?utf-8?B?SHZjdnhUdFpqYlZJcVJuSUZqVzMwK254Z0Yvc0gwOTN4T2VYVDkwSXNPY2Mw?=
 =?utf-8?B?K2VJTFAwZDBBdEVEMG53NHZwSzF4WjVHaytsNzZvQ1JKOWNqeWJEWEFWUkNL?=
 =?utf-8?B?VVFiV01LT2krdjU4OS8zSDFxWElrWVltVVE1VzJjb1JtNkN5Z0FERXUxTTJC?=
 =?utf-8?B?UWpCMlFnaTIwQXZyS1ptMCtza2tFYktreUZOc3pFanY5OFZnZ1ZtRk9EcmFW?=
 =?utf-8?B?elVNaHA2NWsyb1ZIMklXSmRHbmdzZHhPd2htVTVXTHhpSGhKb3hEQm56TWI1?=
 =?utf-8?B?QUpZNFhYMEptS1lVZk1SUWlmSGJqYkI1dnNCWDV2eG8zeUhqMmp3WGE4QkxR?=
 =?utf-8?B?RHNvZjlCeDNZZVpJRXB2OWRSbUI0NnpqRUpWb1YrT2tRcFhiVk1vK0tNUlVy?=
 =?utf-8?B?Z3ExWStUNjRFais3TWhJNnhRQTN0M201eUt0OFJobmhaMjREVXRvZW83Yzlu?=
 =?utf-8?B?eWl5L0UrM2xVb1UxMEozMWsyUVNiTDdKcE04VC9BYWJ4eXkvZ3BhM0dVRGh5?=
 =?utf-8?B?SnVEWDN2TWRhSkdNUDMxaUpjczM3akY4U1U3c0pjVHNZUGJCMnFwb1A5Ym5h?=
 =?utf-8?B?T2ptR2V3V0pqKzdOdEREY05aQWFKSFVTMHNrdTlZN0ZGZEUwb09OWm5HSlM0?=
 =?utf-8?B?L2hSRVloenUxREpaS1RoNDJoblJZZlNtdm5wcHhMM2R2TDZDRmplQkJZNEJW?=
 =?utf-8?B?Z0xEb240L21PZlcxNHFxY2tNRjRHdzNPKy8zTmh2STh4WEd0S1pQSkxSd2VW?=
 =?utf-8?B?N3pIdnAzSnloeEY1d2tSd3diU1JwODhKM1dMWmlRUXpRMGZaQXRmN3FKYS8r?=
 =?utf-8?B?N2N3emRLM0UyTVBwT25INkhQL0lnMGJzQllmMnZMVjhrNFFiMHVpZDlsblpz?=
 =?utf-8?B?ck42RXpCUjB5d0ZhTDZ0Y3VicWtQeDFqa1FmMnVmRk5Ka1R1MTFWQjRXYThk?=
 =?utf-8?B?cnJOVy9nZy9Mb1lhcWc4T1N0MzlNc2d2SE9vZWNqeVNERHpPRFNueDFwWEF4?=
 =?utf-8?B?N2hpYk9pYldQdGdPRVI1NWlENEIzdEF6cDFZSkc1cDU3NkE2dE9ueWhSQ0N5?=
 =?utf-8?B?ZGpoNEtUZnJWYWVVeWtBNGlvWnZrZ1paWmJmMnFVdGpod0V1WDdlNFV0dm1k?=
 =?utf-8?B?SWlTckM5cnRrVUJwOWwxRUtIT0I0U1Y4RTcrTWxYT1pxWlFyM3pySEptbHN0?=
 =?utf-8?B?NEJXM1REWlRGTEhrT09ydTlFZldqR2tHbmVxSGhpa2pOdWZPY25ULytmQ2U0?=
 =?utf-8?B?Uk1LR0lRRVI0Y1Nod0hnT0pHMkZIc0hRdWUvQlArMjNGcVF4QnFWSDN2YjVE?=
 =?utf-8?B?dGxKQktLZmpTampGakUzU3FNUU1ZV0x5Y2xnUVhwaUFBc0xWYmhyOEc0MVE3?=
 =?utf-8?B?ZXVQZVhxaHdKWmxEUUpaV0hNRlJIOVl2WXhSeEhpaWw2OHlVbHlnVXZYa2Ri?=
 =?utf-8?B?VFBLa05WMEpOSmxKTTduT3lXcjc5SHpRSktnRG1OUFViS25GYmMyQU9uc1pr?=
 =?utf-8?B?VWZGRWNhRDNHMGxXLytkaUQyNlFQQkxBUTJZbm4vMmtobTFRVm9VelVoLy8r?=
 =?utf-8?B?WHY2dEtwVzhjdklybFk5MTA4bytMdDVjOWxkS3ROMWgvWDRyQWtxNXUza3U2?=
 =?utf-8?B?cU5oaWM0VkNxTWxwcFEwN3FzSW5MQU5yOC8zUzhJQlRuYXpRTXZlN2plTkQ5?=
 =?utf-8?B?NjlKVVhDR1NDRGdqd2ptNy9aMEV0eVdDTkhMZEZLenltNUpSSi9BY2VpZWUz?=
 =?utf-8?B?L1Jta0lzaHhuRmt1Y0VpOU50Mm5TOHc4OTV1Wmh6SkVuOG5sNSsxRW9RNkth?=
 =?utf-8?B?aFBLeDRXNFRrQS9kYTZEbVVlazFVandUSHZicCtSMjdlWjVuTXNrMTRuM0Rv?=
 =?utf-8?B?eVZrdVFjcjdNeVJ2UnhyVWpHWDFLNUNqWnYxdmVWWGl2ZUEzTHlObDV5M0dn?=
 =?utf-8?B?YjJBeEMxc0h4YUE4QytWUTJ1bnhaZ1JFc2JUZzYyNTk0VURQemxpS25xdzRw?=
 =?utf-8?B?cVdCclNrMis2S2NJMkdnbXRPNUFKeGhnZEwreGt1cHVNY1Vocit2ZThlZWho?=
 =?utf-8?B?WFBqQ2RCTFcyTW9Fb1pRUkZTdXlXdW02TFhkY1RVRzR5OFM2UHgxbVRJZ1g1?=
 =?utf-8?Q?KyoC73xI1D3eVx4Q=3D?=
X-Exchange-RoutingPolicyChecked: lG/DHTyhQip+uS47PASXPFN/6ZXYYZtXEa0/5yWJdrplCQSlMkOcB2LJt1JYVL29LhF1yBTnsx34v7UG7tmBimgPvMl92igK0gb3uO/5Mb5CYiyq5dmZKzVM3dYYid98VykWRMLarHIVtRlqLplQluM8bZQwl4jHmXWuCLD0r9E98dg0qg3QAuoyZfOAqIQPa56g+ldc2e+BNvWQYIvaMWsbVLalRQdvWll0W01RxZy7OZqFxoP5w1j1KNCr9Jt9DLM6fU9N571D8GxckcNG2xukM5nsoszArzq9j/b/jCz82cAxfL4cX1rWBhOv/ntRd3CjHRyLs0DEjXVnsOfETQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c4bf1ab-1e6b-4156-5f07-08df5a89d5b2
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:00:15.2771 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /MwPl7JDbQJiHei8LuqIQAWQTp2GtQ1MrnvtSK90QVtIAimLB7bGzweW6Vftx4o8aeqPbVvWXUbcHZ4ZYoFXNy+Gt/9BE/4JIksfC7yPQ1Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7394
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:33 +0100, Sebastian Brzezinka wrote:
> Add gputop/xe_gputop.c and gputop/i915_gputop.c to the gputop
> executable sources. Pull in the required dependencies: lib_igt_perf,
> lib_igt_gputop, lib_igt_device_scan and glib. Also add
> include_directories('gputop') so gputop.c can include the backend
> headers directly.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/meson.build | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/meson.build b/tools/meson.build
> index 2a6492517..9b742b250 100644
> --- a/tools/meson.build
> +++ b/tools/meson.build
> @@ -147,10 +147,16 @@ if libudev.found()
>  		   install : true)
>  endif
>  
> -executable('gputop', 'gputop.c',
> +executable('gputop',
> +           ['gputop.c',
> +            'gputop/xe_gputop.c',
> +            'gputop/i915_gputop.c'],
>             install : true,
>             install_rpath : bindir_rpathdir,
> -           dependencies : [lib_igt_drm_clients,lib_igt_drm_fdinfo,lib_igt_profiling,math])
> +           include_directories : [include_directories('gputop')],
> +           dependencies : [lib_igt_perf,lib_igt_gputop,
> +                           lib_igt_device_scan,lib_igt_drm_clients,
> +                           lib_igt_drm_fdinfo,lib_igt_profiling,glib,math])
>  
>  intel_l3_parity_src = [ 'intel_l3_parity.c', 'intel_l3_udev_listener.c' ]
>  executable('intel_l3_parity', sources : intel_l3_parity_src,
> -- 
> 2.56.1
> 

Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
