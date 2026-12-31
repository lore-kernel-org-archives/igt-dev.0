Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71F5606A31F
	for <igt-dev@archiver.kernel.org>; Thu, 31 Dec 2026 06:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5Sw8RNV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9855510E07A;
	Thu, 31 Dec 2026 06:19:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 106E010E07A
 for <igt-dev@lists.freedesktop.org>; Thu, 31 Dec 2026 06:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798697920; x=1830233920;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=BPQ7bazWfBF0eHOAU9x2DQjmFak7NTPLgrRN2wTEbTs=;
 b=V5Sw8RNVC8u4byKFw5OhIYBYIdeWQUYi5cCMp+lL47pCDhjtvak8l4YV
 6CKUVLSMLYOAffMRNq/N81EBuHHyHQIdwpwwQhELuMexdxZP024h34RDM
 GBzcbeDmElIStGyxV03dGNDF7972Kh8O46JEIRU/Xuzwt3SQVOsk9xccX
 dzOpTS2dbgVjUDMakFBoGeOfYqwWFZ8eCTL0gNyWUKED5bnJoenPLw2FO
 nNX38fAJ8ipxJRzjt5uu/YnhmJHKcZRu1g/TzHpK4ehLPtOERrxa4H0mD
 g1ExftxULN8Mu77/A5sKzP7HvfBcont6R0OKAef3Eq9d+he+47XgCW0QH g==;
X-CSE-ConnectionGUID: JElV+BJlQvCEviN1InsdmQ==
X-CSE-MsgGUID: KR4lkZKbTwqg9iTVZhM9rg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7631960"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7631960"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 22:18:39 -0800
X-CSE-ConnectionGUID: 5azueZkDSS+wYAlaOJHqIg==
X-CSE-MsgGUID: MqO8PsXwRRSKw4W6I6ih+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20751163"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 22:18:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 22:18:37 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 22:18:37 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.56) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 22:18:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=teezyRZ03EIiqd/oVhJuojzVBQ3hcnUKhMYsZNNxljv5Le4fTH1Lo7+7f1doiFH0QA9y94HWXy29Q7cL//2p1MRA+KKsUsPvRCT2MBJkWtjGbHnOMzaLwELpS4i+GjGo2dr3PwtX03ZIdhEFtpP2cGcd0VelBrNDHXABnpUW67bBJzH2yxedXLVbK0rz4MUnPFnBI9zFtjxUDeI18vyBMGirjETHgEFsi3d6Yw+EktT5TMFMMkBGnzm3F0dcbjMWYVr+UZEDWgm1R/OJ6mB0GuayAC8pQ3iQP0TUc/cO1OG8ZmnWb08toQl73D3QAvQZs4d2HKkoAU846xb7ZBItqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BPQ7bazWfBF0eHOAU9x2DQjmFak7NTPLgrRN2wTEbTs=;
 b=iUMgblkjQc3gHUrtdXsOBCO0V3AijbWBLi1r2csCMs2nPm/SR6YU4SmwbgpZQBfe2Bp+SMJFZrxfB9475ray///Q1Hq4+rd/ficlucYloR+M2Fw8Ewg1R7bxLJF4SWTV9YdJkA7J8PG1ZS9HC3MGuJ9yVzCXXS6FfzMuS+Fpgu00naLxBtqgKiF4d7WhvKxLQ9IqLpT+G0/llZSyqI7ocFJajBua7rE64LtihsDHIZVVbz63+TwTkSJk9Er31zglqqzRm6ORSClHiaDUTOY04fWB7+1MiEH5rFGAVwEYT5JM9tS8AZJKx2SZ8tWVMq5oUDSiDnADeL8P3qQGuSlzRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by PH3PPF5AF05F6D9.namprd11.prod.outlook.com (2603:10b6:518:1::d24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 06:18:32 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%4]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 06:18:32 +0000
Message-ID: <5d8ff3a4-17e3-4854-b0dd-74f29ccd7e25@intel.com>
Date: Thu, 31 Dec 2026 11:48:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v2] tests/intel/xe_survivability: Skip
 i2c-functionality without Xe I2C device
To: <himanshu.girotra@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <ramadevi.gandi@intel.com>
References: <20261230132742.82197-1-himanshu.girotra@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261230132742.82197-1-himanshu.girotra@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0128.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::13) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|PH3PPF5AF05F6D9:EE_
X-MS-Office365-Filtering-Correlation-Id: d1c0fc10-72d9-470e-6696-08df6705e4c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: m6epDZloEHB650CPRQBnCcQOfoq/rj4/CQ794HVenr6D/zD2YjurF3vYu31Fq3vxtpu2Ni8l8fsEaRNSGaA66EcdOJH28hAlaOkyiWVrC07jLU9mC6YhGbtSYPa7G+BTl0tjSF8RQFhQ36ggUdqz0nKkBkf4SC5Sc8d9vCK0oixj7D+mBpge4oILuF6vzcIeT/EpZT/7P8jw7vaY58TzuOo37rfn9hP6Qq3T/5nFe9Hfn2XtSjydVBSzDdJPVqylJyrMe0GXovcxObvm6LmmisXdu6DhhyCUtiv6v7n/kY5Dak4Q72lVp9GjrLGFGK/VYjBR9ECm3cyGqCnKdpiPiRVHcN1MIG1e++aee6tLlZY4zAuwt8WrP0VxxbyVJleF8iLcy7TozyW+x+EttinUr2vKUuqPU9wOw8K0eUNTf/SjG5dJa6OGtkS1ju36vgHZuxswFnfPTNaJLGszBoJceZnfq84iAMjPFbMUhOPMf9dQGWAMYVm/QZDjngVoDeR3aVK25n5e7HLuIBEWhJl3IrNWdrG3HP/oorSSVFlpJczjpQ2EhdyXWdNAvKxak+MPmo6Z6ROybpu97HgOzNae/LKG5WY9PNUFT/Zjb51lJd0a+FudXHxTTjloYmUN+5XL8H8AaGigNv6tJn3TXNal9JKCFXbqBvIJyp1rTmn2WjM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czdBcVdJMm5sQ3plZGN2NkhVaytZaHV1QStpcU14a1VjWHBYaUJnSStrWGJo?=
 =?utf-8?B?THB1cWxCM2o5R2hEc1E2L3laNk5RbHVJUmpRVmVZNnEwcEpPQThsd0JlcTFB?=
 =?utf-8?B?SEg3OHdvK3pwdDZSaWRFUGtyS2Evd1VPbklPZFpZVWN0WTJHR1lxcGoxM21x?=
 =?utf-8?B?V1pYNHhrcnNVOHIvcDVMZEhuNHN0bXhmK3R2RVpqbmk5MC9vczJpQlZQcTBk?=
 =?utf-8?B?WjZ4UUVwNWhMMlI5d3FnbUJCYktoL2QvWEhDc3NPRjBFRHBFRE5HSTN3Q2ph?=
 =?utf-8?B?eHMrWm00N0lzT0tlb0NuUlJhMDJ3WkhaZEFCMmhWK1RGS0JzMGZ6SVdXdE1n?=
 =?utf-8?B?RCt0dUdlUURLcXh4Yk9hMVNaQXRyU0NFbFoyQUVoNTUxbWFYa0FvOHE2UnRx?=
 =?utf-8?B?K1M4WTlhL1BpTjZBV2V1M0Z3aEYwWTh2cEFBMXN3ZSsxRVNmQkJhMDY2dlRY?=
 =?utf-8?B?Vk12SnptbmNCbk5rVE53R012YXNnTEtOT3EwMm43SXhZb1ZWcFh0eWQ0THR0?=
 =?utf-8?B?eEF0SWhUaXdaYmFvaTIzbUxRN29lOThnS3lSdFNPMW11azJKbFFUY2R0aXRJ?=
 =?utf-8?B?UzI5VGVobm9ZUU1RTU5NWjZwbWIvZHJqOGY2bGNnek9Yc1lJTko2dDhTWGFV?=
 =?utf-8?B?VHhyOHk4S2laYmRPRlhMa3B0ZlNHK2ExWms1aE1kbzFHYU0rM0ZNS1JlWS9R?=
 =?utf-8?B?cUZ2MlRGMGpYazJ6SWVKOHBzZEtxaFEwTnVnVzl0ekVKZTVuclYzYXBZc1lP?=
 =?utf-8?B?UlBHZitsRWNaczBPaEE0RkJuY09Zb0hXRWlEd0NqS1ZvY2xZNlgrODdkaEZY?=
 =?utf-8?B?a2R6c3ZjWEFTR1BBZGEwSGsxYlhVZDlOQjBPUVNDck1QVy9qd1Z2NkltVThv?=
 =?utf-8?B?VHRaZHpwYVY1ZnVZVkRac3hkSTFWQ2ltd2VoT1NLM0MxcThFbk5UMkl1NWZ5?=
 =?utf-8?B?VmwwTVRRakhFMnBZRUxsVExKL2QvV1U5N3NsU2tLS0hENytJQUU0b3h4Umk0?=
 =?utf-8?B?U3NRUHViVWFGdk55NUNOaEcvc2dML2I0dmMrY01tUzNtZkMybm94S29HNjRR?=
 =?utf-8?B?L3pLelRLMW52YkR5c01HYmlWb2dsVk1oeWlPTlA4NWNoZEU1b0x3QnplYy8r?=
 =?utf-8?B?NTI4YnZlaEJxQnUya3kySy9maTduOTk4cmM5UUZrN1hlcTBwcE5XYWdYWnFh?=
 =?utf-8?B?ckM4a1pHYjNsdU8rRys4THZ4S3ByVEdJQkc3aFJndXRHNkxrOFZ4RUQ5L0cx?=
 =?utf-8?B?WmttSGVsTmZNTWp6WktIY3dCZ1kremtMS1pIc0hTWFhBaUhwQWc1dk1sNUVj?=
 =?utf-8?B?b2hFQnhWVnlCMzBMTVIrZWQ4b0dySXFLcVg1dnNyMC9VRVJtdVNaam5rQ2tP?=
 =?utf-8?B?TWltc0NUL2hwRGdvSTBIMEZwWWp5cktiVndvQVhNNllmaFdPa2V6UUczZWRQ?=
 =?utf-8?B?VCtycFhRSyttMlNpa2FJdlN4Zk96NUxTM3k0dWRRdkpwN2hOQXVud082MFNo?=
 =?utf-8?B?RDIyMnVpMzhLcytUdm5IWEJaMHdBdVZqV05JeWNWbGlTWXFYU2JoSkZRd2J4?=
 =?utf-8?B?QjUrSGhSOXcxUjBCeFlQRVZLM2RmYlREUUx5OUtWaGdETFR5VitiaGltRzdT?=
 =?utf-8?B?dVA0SHFTNGRUQThxaVZsUmpwc2hZV2YrRXVia3NJUS9kSnFTb0dnVVozTUMr?=
 =?utf-8?B?aTV2dlRvWlBKY1N2YWFmcTdwMTVVNkZjRDg1MUNydFFwT3p5Z29KbDZONUtU?=
 =?utf-8?B?OXBNVUxrV1h1MmwyL0NySk9VbHJLVUNSTDUwQXBnK040YldhUnNVdmJ5UVNj?=
 =?utf-8?B?ZUJZcldQamNpQmRSbWROdnpTUm82R3NhajE3SVh3UnhXNTR6cUtBZWcvYWdr?=
 =?utf-8?B?VG90TGx2MVNRZUtmL0phVElaMDlRZm9vRzRkd0JGWUJaMjFTazhyaGMvZE9r?=
 =?utf-8?B?aGQ2QUVOdkhEZDZyejcwMkRma3AyMmtsbzA5bURBamsvdEFYbERRZXhBNXZI?=
 =?utf-8?B?SGd5dGNCNGZKVFJsZElhZkNUNHZDZUJWZko2d0NhUEhob3pVczJoei81QU1T?=
 =?utf-8?B?bkpaTENsMDhHeHc4ZFpSSUM2TUlsczl2SVg3VmhJL1NEenZzTW5RNVc1UEZR?=
 =?utf-8?B?b1VROU9SSEhqSGtRZHltL1RPallBS3dTYVlFMnRPdjlBNlBUSEtuWDFycDM0?=
 =?utf-8?B?c1Rxbmd2Y1NjK2k0TUVZRU9BczB3NzR4bnVxb1R3a3U2OU9qM3VEcFlqak5H?=
 =?utf-8?B?clAvMUxuMHVVZ3RzZDRncXVQU3pCcmEyOWtXOXY3WW0yT1ZNR2ZERkJKWkxz?=
 =?utf-8?B?U3A4dENhOG9mK2N4aTN6dGRxT3hxblhVSnFHZHhtMFlOdXRFMW93UT09?=
X-Exchange-RoutingPolicyChecked: ggpMqQFL4bOrbOrKbKfOeqsVlVp7G6hgkRelw2t6zROHkW53/p7GFyxngG2XqLY6Iz1151WU3OC9f46/9z6XSQzm/qf/mFFBu7PlEqjR16kcYpCZNAAc3cSGGpitBQSfiNA5aKjnEpYOIci4qOgEfpalkO1PUa/t/fqSkLtr/kx45rHeiOFeVlndxlxXnXkxgT1RiDAa1UG3CeXAgxI5m8255V02yCkDwF0NjUClIjq4HPyR0TB4KB8r7oHWv59FLCh9oVtmo39p+vR8kpHbycxEd7iWKfzg9DGeM+PYGcdH6j+oKolZsB0an9dbpBZZTpOWQUykNOkyRfjFObgclw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d1c0fc10-72d9-470e-6696-08df6705e4c2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:18:32.3560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oouoCWtiYf4t/V+/ti9vMgZQUk/vc4yzEzZ1fqTy5xZvTzlsuFFevCwA9RobkIVwMmevS+6/NeXpKiAMeimgxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF5AF05F6D9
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 30-12-2026 18:57, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
>
> The i2c-functionality subtest only runs its checks if an i2c adapter is
> found, and otherwise returns without any assertion. A system without
> the Xe I2C adapter, either because the card has no AMC or because the
> KMD was built without Xe I2C support, therefore reports PASS although
> nothing was tested.
>
> Skip with an explicit message when no Xe I2C adapter is found.
>
> v2: Skip on find_i2c_adapter() to minimize the change (Anirban)
>
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
> ---
>   tests/intel/xe_survivability.c | 21 +++++++++++----------
>   1 file changed, 11 insertions(+), 10 deletions(-)
>
> diff --git a/tests/intel/xe_survivability.c b/tests/intel/xe_survivability.c
> index 476802851..6e38db220 100644
> --- a/tests/intel/xe_survivability.c
> +++ b/tests/intel/xe_survivability.c
> @@ -198,19 +198,20 @@ static void set_survivability_mode(int configfs_device_fd, bool value)
>   
>   static void test_i2c_functionality(int configfs_device_fd, struct pci_device *pci_xe)
>   {
> -	if (find_i2c_adapter(pci_xe) >= 0) {
> -		/* Enable survivability mode */
> -		set_survivability_mode(configfs_device_fd, true);
> +	igt_require_f(find_i2c_adapter(pci_xe) >= 0,
> +		      "Xe I2C adapter not found (no AMC, or KMD built without Xe I2C support)\n");
>   
> -		/* check presence of survivability mode sysfs */
> -		check_survivability_mode_sysfs();
> +	/* Enable survivability mode */
> +	set_survivability_mode(configfs_device_fd, true);
>   
> -		/* Check i2c adapter after survivability mode */
> -		igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
> -			     "i2c not initialized\n");
> +	/* check presence of survivability mode sysfs */
> +	check_survivability_mode_sysfs();
>   
> -		set_survivability_mode(configfs_device_fd, false);
> -	}
> +	/* Check i2c adapter after survivability mode */
> +	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
> +		     "i2c not initialized\n");
> +
> +	set_survivability_mode(configfs_device_fd, false);
LGTM,
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
>   }
>   
>   static void test_spinner_after_recovery(int fd)
