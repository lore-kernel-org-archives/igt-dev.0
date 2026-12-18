Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC9C606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FR3q1SgI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B577F10E0D7;
	Fri, 18 Dec 2026 10:59:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D53710E0D7
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797591485; x=1829127485;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=66c9S1u0/TSsbUt0VKxe2K9qkkJq3WjE0xizz0HOjOc=;
 b=FR3q1SgIuosyKPqOVpiv9Rm7Ch7CuXhNzBz1G46050TIToICgdOWlEMQ
 Bv9Yy59L+beYXR+SiG7Hc7FG+Ux92S0zdWSPUFM8/HzwZU20e3oyoCheE
 THn/0eBRNwCCpF899jdWsNMUDr3iTYEU+kNYZA5yNo0M3+RMBSwsgYwo1
 kHuMq4dCXp8dXUXHRARt7DaJXPqVLSymXPUn2t5qXYjlcTe93XWwHdaQM
 C3hsFiHoA1GKXVtxsC8tptf/HJ5pvbrcX6pyrIFXFFKP+UTXud2IQdkLi
 JVTYh4P8upYYagzgb/B3BaDJU9jqVkunXQ6XH8Y4UGT7eD9TYGaTjzVst g==;
X-CSE-ConnectionGUID: r5sziefWSlOosgz39LG3lg==
X-CSE-MsgGUID: FTvCn7ZCThOyaOIErKOMBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6625055"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6625055"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:58:05 -0800
X-CSE-ConnectionGUID: roPQS8HoQdGQU/pY5xQkSQ==
X-CSE-MsgGUID: S92b2GWdSea0KTqJEk7C3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17736144"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:58:04 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:58:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 02:58:03 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:58:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SA+gzU24XESxP+yNAv5pjg+ivbWquS+4S2xP5NLi2y/VjzN+6ziWUOVYu1DBuzkne4Ah5fUFo9WmrHGTth0J4/QJdvShbr1E7anC9xmX2ETOdVZeEr/GQ3l+R/CtIKYj2CkRM1nC1kht6xx7JUUMgSxiazdF66wZjqZScxA3wmFn3liV7QXWHtCyVXAxUcaEvSlUaUA+VXBR4O1YlduFG3cwvQliffXodcQzazEgi2RWBsASV9y/WsRdzf2uAnAwKcWik4zdFANi5nIF/5o1qFPwv8BCCPjEmYiaFf26IiTutq5tT+KkjLMCr4CS7bRKzdv83mEZlNXHYcU1ToTbig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=66c9S1u0/TSsbUt0VKxe2K9qkkJq3WjE0xizz0HOjOc=;
 b=IQ/oqyWfmuvRuv/E+GsOPANBcXFpPKun9rpvLmhQucb+2bFphHTlgbQvLCmUSpONhwWI+pxHi3CRPSYh2JbSUiwa2iiSnFgRt+WQYPVjf0L68I9iRjo/fdFod/kKJPIFt9p3ub751uNa6dEGy5z5qQl6GiBDuYVkG8IhQkgjWhJYAuiNldkh0j9n8ppss8Brjj4qPvG4Gf4dzhpC3bspEB5WRkE2OkPGmGUArPfU0Ur1A+6+kcamCj1Jbre7LaYif8aM64XGg7hZvfQMm4koIRIw+TECkSPde2jZFC6s5VJYmu1s29tUyMrufZuB+zLyLGB15DPfBPq+UQPD974lPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by DM6PR11MB4691.namprd11.prod.outlook.com (2603:10b6:5:2a6::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:57:56 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 10:57:56 +0000
Message-ID: <ef7765cf-b991-4d1c-a579-c0ba37f04deb@intel.com>
Date: Fri, 18 Dec 2026 16:27:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] tests/intel/xe_err_injection: add CPER section
 descriptor validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
 <20261216103500.2583912-5-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261216103500.2583912-5-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0072.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::19) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|DM6PR11MB4691:EE_
X-MS-Office365-Filtering-Correlation-Id: ccf9882c-fa99-4e17-f7f2-08df5cf5c54d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261022113327099003|261022075727099003|261022105027099003|261026121527099003|261026130827099003|261026140227099003|261028144727099003|261026135527099003|261022115727099003|261021123027099003|261021121427099003|261021130227099003|261102123227099003|261021133027099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: t/3OHQGV7a5hGk1avo87E5oLvj6LhmwbFCtdBkbynrWQ7yLczQ2R6yg20t66vCPVkcTctDDu3fHHn+03/ylay0LPSvDjs2qjwcg+NwYdmfn7Voyptl44WNdf3hW9FwJxFOy8jZ5VmAQ4yEtrS1s/jKUhjpwlNmTS1fTd0yVcFbcL5pwbOHEwTG8CPY1NhNtT1a3zRLFRI42ubhW3LTGPo6rhk2Uxi+LvaRqOYVaW2rNNuRrMldX/EpKTxVAZHXODDWmt+WevmsO5nbjyX2jsLjhZ1kQaGr348H1gCDGGGpWxzRnpK7ENNKcPdRKh4o/gx9bFixAIyxWuRh4SeZ8fu+9GqDWWWIgjnFI2zC3NJmWqPqXri9JwWDwKvockdIFj3HfY0FOK/kEGSFQtiSGipgdtnMoHqL2CSLzD1oxnYSkrKb1CUaHBkF9QHlJnkIaDk8wZZY/ffuqy2VhJ8cfiKPOnywFfz0QeDlJXEFShU6T5tmhUOleKvKEgM+1vKQa8zj210tfqtykFMPlgMI5VvXzCpaZlZMLwgHfcwLAo1kk4UxS8v9JMkk31zEUK83NM2FPZgRqDvM+Ncg8iQ1zoKwWQM16CxR1IzgRcnclndlaoNqEajCIcZZpAmX6xezekovyFhf9sorYTBob9Pr/1Mq37Enar8DmlVQ2SkNSaW3w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261022113327099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026130827099003)(261026140227099003)(261028144727099003)(261026135527099003)(261022115727099003)(261021123027099003)(261021121427099003)(261021130227099003)(261102123227099003)(261021133027099003)(261021135927099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkZlQ201R0JsV1pUQUFPTklrQ1kyMGx3aXZLUVUwcDg5N1pnZTBsNHI4WjJZ?=
 =?utf-8?B?RHdHT1lOMGdLOHd6V3B5Zjc5enRiQzQzMk9mOGZXbVlQK3UrQm1ZYUZSS2ZE?=
 =?utf-8?B?cllWMUo2N3BHQjc5RDVEYTEzTlJ2Q2Rzc1dhQ2FWK1oyckMyUkRtQ1RpbTNV?=
 =?utf-8?B?Vno1YVBFNVRxb0NQNUdFejVTc3ladW80U3JFb1dOZ0hVWnZvSXQ0ZVFhSjdv?=
 =?utf-8?B?Q1JoaytuN0EyUDkxK3NDNXo3LzhBNXlZa2NMRTU1SFFyZFRLNElSUldzT0pM?=
 =?utf-8?B?WUJha2pVU0d6bGszcFUvNlpucGdRWDNtTW5HNFhzOXhRaTlWczRHTVBsNHNE?=
 =?utf-8?B?UWt2YzhGbXpUdVIxVnIwNnF6dDVhRVFWQmRLTlZIVVRqWkRnTHVVcm52L0h3?=
 =?utf-8?B?RjBHY2lwbzA2cFEvZkhDQTloRDA1M3BsYjFRUUsyTTM0eERNVTRvNEs0bU9v?=
 =?utf-8?B?blVxUStrOW8zQ29QanZzNWg0UVdFaG96YXZjRnJVK01pd0JmZld1cWdFY2Nu?=
 =?utf-8?B?UXdQSlBNMGkxWHI3QVFDcXJYRVV0ZXhXRGErV3pXUkQ3U2FpclMvUjdEdWpi?=
 =?utf-8?B?dUd0WVdmR1dVbk1Jck5CanhLZXJLOUZNYWJFdForK0x4bXpxS05GQmVNeURs?=
 =?utf-8?B?dmdGU1hSalZ5RjFFT2RZOGZhMDBqMXorYnZrdnNsYjgwWUc4WkFUUVhQNWta?=
 =?utf-8?B?Z1p4ajFrU3NIbU84N0xRSjFmK3EwdEREY0dtbEExdDEycWlGSmk1RkZ4cHFU?=
 =?utf-8?B?VGRTMDZsckhweEhJem1EUWJKMC93Y0l5VFlqUGdNVHJqVVlDRnBuTDZHaDZV?=
 =?utf-8?B?a2hVMEx3REdMNEJocU5sQkNBUXd5bTZnT2xkZDNJVmIrVlJPV3NsWnlxZ3hz?=
 =?utf-8?B?U203V3JZVC9uVzdMMjlUWXo0azlzTk5STDRlNU5Jd0t5aFZkRDZoRDhYTzQv?=
 =?utf-8?B?eWNSMjdRTUNWSHNwUEdMazR3QTdaUUFmcWhDR3NwQzhLb2hlbkY5M204b1Vh?=
 =?utf-8?B?SjNqR1hGOEV2NWd4V2dqQy9lU20xUnVoN0YxQkliTDUxc3RudXczK1k1N0xC?=
 =?utf-8?B?WmNyNkhKVU1SME5xVDVJZjhFSnBJTWF0ZUZpY2YwUGJPQ2gzVWpjaXNsMG5O?=
 =?utf-8?B?ajZlNmNpRlhRSkFZY0l2RU5ZNkwxdW1JeUlqdy9PRlRDNGM3Zmt6QXVPZmJN?=
 =?utf-8?B?RHc3MEhzOHo4aFQxNU9DT25jaW52a2V5VS84dmhBeGhtTDRsWFpNbHE5YXBa?=
 =?utf-8?B?Umhwd1dBVGpZNGEzODRPeHR3S3YyaFZLalcwUkVJdzViemRKM3JaRU9rNnc0?=
 =?utf-8?B?VVhrdlJPK1U4Q0VOZUluTjB4YjNQcDI3b1orUUlUcTdEMVJCNG9sc09HQ21X?=
 =?utf-8?B?UENsTU9aRXlTdHFVSFkzU0xNWkJ5em5JbExEQXNwZm9DekdPTWhmNU5iVmo1?=
 =?utf-8?B?NGp4UC9leW9jVjRUSHJrZlFpM1JZdyt4KzNqNlNSdDJwNnVKK3dqVks3MVhY?=
 =?utf-8?B?Z1VIMm9XYWVUc3dQbGpKVFhzZEdPUUgwUFpqVWxNUkQ5VEpNMmxOZjM2WHV6?=
 =?utf-8?B?ZVRiSHo5T21sMmxjL0RGZ0VoS01EczZWZ0xFTzFVVGViNGxVRGhMS1p3TUlB?=
 =?utf-8?B?UjJjRURuV0FIYXpzK0txMkJrdnJoUjhZTGNtS3R6Qi9UOXFOa1pKWGxDUmpN?=
 =?utf-8?B?QUcra2JmT25mNSs2YUpseGhXZjUwYVI1SWJIdS9LaEIrTTF3d0hVaWZlbjRq?=
 =?utf-8?B?Rk81djgwMnphRHNibC91cUM5bDY3ME5WWGI0YXNvR1F5RjRVOTZHVlBPWXdX?=
 =?utf-8?B?NFU2T0tMbndPRWxpbzV2OE9kUmJxaUtHRGlucS9BS2xucFlCZkpvVXc5NDZP?=
 =?utf-8?B?MkxaaDluMDJselk1WkZjNEQydDZtRnZ6a0tuamFtYzNMbXpEWGxHVUpOQVdY?=
 =?utf-8?B?cEdZUkMrZ1FFMjI4UHF4R2czUmhUV3ZIS1E3RFpkdVViVDJXK1BkRGd3SFdY?=
 =?utf-8?B?RnMwbVlJaVExcS90SGR5UkpkNkJvMWRkbktmNkJkV054T25JLzRoYnBoSFJh?=
 =?utf-8?B?Ynp0MXExZmMvZlVpZFZObDV6MFA2N0FQRUhaTDRtek1aUVpGbzB4Mjg0dEZ5?=
 =?utf-8?B?Y1BSd1ZkTWsyK2k2MFYxd085NUlxQ2h2TXV3eGpjamRKbGxaMGpoNlVLU2ZV?=
 =?utf-8?B?UUlCeEtmNW9JeVhyTWVDT21WM0FMaTdmTWorOC94Znd4Y3I4VHhmQU5XcGVk?=
 =?utf-8?B?amlocmFMVVZmUkFCNzJHbUNZKzZ0d1U3THJ1NldrVVRRQU5EUHRlR0x2dmxo?=
 =?utf-8?B?T3pPSllHRlJQblExc2MvNTR3T2t1a1hhUE9zTW1mNStHSFJkLzB6Zz09?=
X-Exchange-RoutingPolicyChecked: S/kVjBdOIh5UPHVXDes//vf1M9xEMC6rX29wpur+iKnVo6I32gQJ4HzjylML3gBeQNmhy9xD79klVsOw+SBCTKmYfpPr9chzoN+97ftAlK9iNr+WICnHSQXtk40/gSGqazja3doisdUflyKmJ1cQuXpcR6a7wlMAIIeX2MoASLki3qXvYcpIv6q3SWcboQJiqdtS+feXFq8yWjavhvKQi3x+87h8W7gi2hrC9UqE9mO2ugISO/n3mB4kuImOcVCgBWaYM8PAbUD0RIEJGDrtKzA4Gnp7bcij9f1G3OocEP18Xez05EXIHbfSe7KpctfxC3FG98eGEpTGX6gfz40xfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ccf9882c-fa99-4e17-f7f2-08df5cf5c54d
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:57:55.9998 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cqbMh+imlxnonDnez5bDlw6AdP43W/be7WbiwXfkbQg1bKws3g5TC1Uj05NQa61VsB14vDxmQu90JFyxtrhGIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4691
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 16-12-2026 16:05, Ravi Kishore Koppuravuri wrote:
> Add cper-section-descriptor test to validate the CPER section
> offset, length, revision, section type GUID, and section severity
> fields.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v4:
>    - Move the common CPER record capture functionality out of the subtests into
>      a get_cper_raw_bytes() helper (Soham)
>    - Compare the section_type GUID as a string against
>      INTEL_CPER_SECTION_ACCEL_GENERIC_STR instead of hard-coded byte array (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Replace numeric constants with macros
>    - Align all assert messages to a common pattern
>    - Cosmetic changes (Soham)
> v3:
>    - Cosmetic changes
> ---
>   tests/intel/xe_cper.h          |  10 +++
>   tests/intel/xe_err_injection.c | 121 +++++++++++++++++++++++++++++++++
>   2 files changed, 131 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index bb46f104d..d57466abd 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -29,6 +29,7 @@
>   #define CPER_RECORD_SIG			0x52455043U  /* "CPER" */
Could the alignment be made consistent?
>   #define CPER_RECORD_SIG_END		0xFFFFFFFFU
>   #define CPER_RECORD_REVISION		0x0100U
> +#define CPER_SECTION_REVISION		0x0100U
>   
>   /* Byte offsets of CPER record header fields */
>   #define CPER_RECORD_SIG_OFFSET		0U
> @@ -38,6 +39,13 @@
>   #define CPER_RECORD_SEVERITY_OFFSET	12U
>   #define CPER_RECORD_LENGTH_OFFSET	20U
>   
> +/* Byte offsets of the first section descriptor fields, which follows the record header */
s/fields, which follows/fields, which follow/
> +#define CPER_SECDESC_SEC_OFFSET	128U
> +#define CPER_SECDESC_SEC_LENGTH_OFFSET	132U
> +#define CPER_SECDESC_REVISION_OFFSET	136U
> +#define CPER_SECDESC_TYPE_OFFSET	144U
> +#define CPER_SECDESC_SEVERITY_OFFSET	176U
> +
>   /**
>    * CPER error_severity values (UEFI spec Table N-3)
>    * CPER_SEV_RECOVERABLE == 0
> @@ -60,5 +68,7 @@
>    */
>   #define CPER_RECORD_HEADER_SIZE		128U
Could the alignment be made consistent?
>   #define CPER_SECTION_DESC_SIZE		72U
> +#define CPER_UUID_SIZE			16U
> +#define CPER_GUID_STR_SIZE		37U
>   
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index d325d5c50..4e986066a 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -886,6 +886,18 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
>   	return word_val;
>   }
>   
> +static void cper_guid_to_str(const uint8_t guid[CPER_UUID_SIZE],
> +			     char guid_str[CPER_GUID_STR_SIZE])
Is a comment needed here to explain the GUID byte order? It is not 
obvious why the first three fields are swapped.
> +{
> +	snprintf(guid_str, CPER_GUID_STR_SIZE,
> +		 "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-"
> +		 "%02x%02x%02x%02x%02x%02x",
> +		 guid[3], guid[2], guid[1], guid[0],
> +		 guid[5], guid[4], guid[7], guid[6],
> +		 guid[8], guid[9], guid[10], guid[11], guid[12], guid[13],
> +		 guid[14], guid[15]);
> +}
> +
>   /**
>    * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
>    * capture the xe_error_cper trace event and decode its cper_raw field. The
> @@ -1078,6 +1090,107 @@ static void test_cper_validate_record_header(int drm_fd)
>   		 sig, rev, sec_cnt, sev, rec_len);
>   }
>   
> +/**
> + * SUBTEST: cper_validate_section_desc
> + * Description: Validate the CPER section descriptor fields in the
> + *		xe_error_cper tracefs event.
> + */
> +
> +/**
> + * test_cper_validate_section_desc - get the raw CPER record with
> + * get_cper_raw_bytes() and validate its first section descriptor, which
> + * immediately follows the record header:
> + *   bytes 128-131: section_offset >= CPER_RECORD_HEADER_SIZE + section_count *
> + *                  CPER_SECTION_DESC_SIZE and < record_length
> + *   bytes 132-135: section_length > 0, section_offset + section_length <=
> + *                  record_length
> + *   bytes 136-137: revision == 0x0100
> + *   bytes 144-159: section_type GUID == INTEL_CPER_SECTION_ACCEL_GENERIC_STR
> + *   bytes 176-179: section_severity == CPER_SEV_CORRECTED and equal to the
> + *                  record error_severity
> + */
> +static void test_cper_validate_section_desc(int drm_fd)
> +{
> +	uint32_t sec_off, sec_len, sec_sev, rec_len, rec_sev, min_len;
> +	char actual_guid_string[CPER_GUID_STR_SIZE];
> +	uint8_t actual_guid[CPER_UUID_SIZE];
Could shorter names such as guid_str and guid be used?
> +	uint16_t sec_rev, sec_cnt;
> +	uint8_t *byte_arr;
> +	size_t len;
> +
> +	byte_arr = get_cper_raw_bytes(drm_fd, &len);
> +
> +	if (len < CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE) {
> +		free(byte_arr);
> +		igt_assert_f(false, "cper_raw too short: got %zu bytes, min %u\n",
Could the wording be consistent with the 
test_cper_validate_record_header() ?
i.e. "CPER raw dump too short"?

Regards,
Soham
> +			     len, CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE);
> +	}
> +
> +	/* Decode all fields */
> +	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
> +	rec_sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
> +	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
> +	sec_off = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_OFFSET);
> +	sec_len = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_LENGTH_OFFSET);
> +	sec_rev = byte_arr_get_u16le(byte_arr, len, CPER_SECDESC_REVISION_OFFSET);
> +	memcpy(actual_guid, &byte_arr[CPER_SECDESC_TYPE_OFFSET], CPER_UUID_SIZE);
> +	sec_sev = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEVERITY_OFFSET);
> +	free(byte_arr);
> +
> +	cper_guid_to_str(actual_guid, actual_guid_string);
> +
> +	/* section_count: bytes 10-11 */
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
> +
> +	/* Section bodies start after all section descriptors */
> +	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
> +
> +	/* record_length for bounds check */
> +	igt_assert_f(rec_len >= min_len,
> +		     "CPER record_length too small: got %u, min %u\n",
> +		     rec_len, min_len);
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	/* section_offset: bytes 128-131 */
> +	igt_assert_f(sec_off >= min_len,
> +		     "CPER section_offset too small: got %u, min %u\n",
> +		     sec_off, min_len);
> +	igt_assert_f(sec_off < rec_len,
> +		     "CPER section_offset too large: got %u, max %u\n",
> +		     sec_off, rec_len - 1);
> +
> +	/* section_length: bytes 132-135 */
> +	igt_assert_f(sec_len > 0,
> +		     "CPER section_length too small: got %u, min 1\n", sec_len);
> +	igt_assert_f(sec_len <= rec_len - sec_off,
> +		     "CPER section_length too large: got %u, max %u\n",
> +		     sec_len, rec_len - sec_off);
> +
> +	/* revision: bytes 136-137 */
> +	igt_assert_f(sec_rev == CPER_SECTION_REVISION,
> +		     "CPER section revision mismatch: got 0x%04x, expected 0x%04x\n",
> +		     sec_rev, CPER_SECTION_REVISION);
> +
> +	/* section_type GUID: bytes 144-159 */
> +	igt_assert_f(!strcmp(actual_guid_string, INTEL_CPER_SECTION_ACCEL_GENERIC_STR),
> +		     "CPER section_type GUID mismatch: got %s, expected %s\n",
> +		     actual_guid_string, INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
> +
> +	/* section_severity: bytes 176-179 */
> +	igt_assert_f(sec_sev == CPER_SEV_CORRECTED,
> +		     "CPER section_severity mismatch: got %u, expected %u\n",
> +		     sec_sev, CPER_SEV_CORRECTED);
> +	igt_assert_f(sec_sev == rec_sev,
> +		     "CPER section_severity mismatch with record error_severity: got %u, expected %u\n",
> +		     sec_sev, rec_sev);
> +
> +	igt_info("CPER section descriptor OK: sec_off=%u sec_len=%u rev=0x%04x sev=%u GUID=%s\n",
> +		 sec_off, sec_len, sec_rev, sec_sev, actual_guid_string);
> +}
> +
>   enum xe_err_injection_type {
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
> @@ -1112,6 +1225,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
>   	XE_CPER_VALIDATE_RECORD_HEADER,
> +	XE_CPER_VALIDATE_SECTION_DESC,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -1123,6 +1237,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_RECORD_HEADER:
>   		test_cper_validate_record_header(fd);
>   		break;
> +	case XE_CPER_VALIDATE_SECTION_DESC:
> +		test_cper_validate_section_desc(fd);
> +		break;
>   	default:
>   		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
> @@ -1182,6 +1299,10 @@ int igt_main()
>   	igt_subtest("cper_validate_record_header")
>   		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
>   
> +	igt_describe("Validate the CPER section descriptor fields in the xe_error_cper tracefs event.");
> +	igt_subtest("cper_validate_section_desc")
> +		run_cper_test(XE_CPER_VALIDATE_SECTION_DESC, fd);
> +
>   	igt_fixture() {
>   		xe_mmio_access_fini(&mmio);
>   		drm_close_driver(fd);
